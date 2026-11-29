import SceneKit
import UIKit

/// Soft HT ranch kennel accents near house — runs, dog houses, water bowls, toy basket, shade.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesKennelLook3D {

    static func applyAll(on root: SCNNode) {
        addDogRuns(on: root)
        addDogHouses(on: root)
        addWaterBowls(on: root)
        addToyBasket(on: root)
        addShadeAwning(on: root)
        addGroomTable(on: root)
        addLeashPegs(on: root)
        addFeedBowls(on: root)
        polishKennelMaterials(on: root)
    }

    // MARK: - Runs

    /// Soft fenced dog runs.
    private static func addDogRuns(on root: SCNNode) {
        if root.childNode(withName: "htDogRuns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDogRuns"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let run = GeometryKit3D.dogRunPen()
            run.position = SCNVector3(p.x - 6.0 + Float(i) * 4.0, 0, p.z - 4.5)
            group.addChildNode(run)
        }
        root.addChildNode(group)
    }

    // MARK: - Dog houses

    /// Soft dog houses inside runs.
    private static func addDogHouses(on root: SCNNode) {
        if root.childNode(withName: "htDogHouses", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDogHouses"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let house = GeometryKit3D.dogHouse()
            house.position = SCNVector3(p.x - 5.5 + Float(i) * 4.0, 0, p.z - 5.2)
            group.addChildNode(house)
        }
        root.addChildNode(group)
    }

    // MARK: - Water bowls

    /// Soft water bowls.
    private static func addWaterBowls(on root: SCNNode) {
        if root.childNode(withName: "htDogWater", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDogWater"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let bowl = GeometryKit3D.petBowl(water: true)
            bowl.position = SCNVector3(p.x - 4.8 + Float(i) * 4.0, 0, p.z - 3.8)
            group.addChildNode(bowl)
        }
        root.addChildNode(group)
    }

    // MARK: - Toy basket

    /// Soft toy basket.
    private static func addToyBasket(on root: SCNNode) {
        if root.childNode(withName: "htDogToys", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDogToys"
        let p = WorldCoords3D.place(.house)
        let basket = GeometryKit3D.toyBasket()
        basket.position = SCNVector3(p.x - 4.0, 0, p.z - 3.2)
        group.addChildNode(basket)
        root.addChildNode(group)
    }

    // MARK: - Shade

    /// Soft kennel shade awning.
    private static func addShadeAwning(on root: SCNNode) {
        if root.childNode(withName: "htKennelShade", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htKennelShade"
        let p = WorldCoords3D.place(.house)
        let awning = GeometryKit3D.marketAwning(
            color: UIColor(red: 0.45, green: 0.55, blue: 0.4, alpha: 1)
        )
        awning.position = SCNVector3(p.x - 4.0, 1.8, p.z - 4.5)
        group.addChildNode(awning)
        root.addChildNode(group)
    }

    // MARK: - Groom table

    /// Soft pet grooming table.
    private static func addGroomTable(on root: SCNNode) {
        if root.childNode(withName: "htPetGroomTable", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPetGroomTable"
        let p = WorldCoords3D.place(.house)
        let table = GeometryKit3D.examTable()
        table.scale = SCNVector3(0.55, 0.7, 0.55)
        table.position = SCNVector3(p.x - 7.5, 0, p.z - 3.5)
        group.addChildNode(table)
        root.addChildNode(group)
    }

    // MARK: - Leash pegs

    /// Soft leash peg rail.
    private static func addLeashPegs(on root: SCNNode) {
        if root.childNode(withName: "htLeashPegs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeashPegs"
        let p = WorldCoords3D.place(.house)
        let pegs = GeometryKit3D.leashPegRail()
        pegs.position = SCNVector3(p.x - 7.0, 1.3, p.z - 2.5)
        group.addChildNode(pegs)
        root.addChildNode(group)
    }

    // MARK: - Feed bowls

    /// Soft feed bowls.
    private static func addFeedBowls(on root: SCNNode) {
        if root.childNode(withName: "htDogFeed", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDogFeed"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let bowl = GeometryKit3D.petBowl(water: false)
            bowl.position = SCNVector3(p.x - 5.2 + Float(i) * 4.0, 0, p.z - 3.5)
            group.addChildNode(bowl)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft wood + fabric toys — ranch neutrals.
    private static func polishKennelMaterials(on root: SCNNode) {
        let names = [
            "htDogRuns", "htDogHouses", "htDogWater", "htDogToys",
            "htKennelShade", "htPetGroomTable", "htLeashPegs", "htDogFeed",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("toy") || n.contains("fabric") || n.contains("awning") {
                        mat.roughness.contents = NSNumber(value: 0.85)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("bowl") || n.contains("metal") {
                        mat.roughness.contents = NSNumber(value: 0.45)
                        mat.metalness.contents = NSNumber(value: 0.4)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
