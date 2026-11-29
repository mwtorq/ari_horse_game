import SceneKit
import UIKit

/// Soft HT greenhouse accents at garden plots — glass bay, benches, misters, seedling trays.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGreenhouseLook3D {

    static func applyAll(on root: SCNNode) {
        addGlassBay(on: root)
        addPottingBenches(on: root)
        addSeedlingTrays(on: root)
        addMisterPosts(on: root)
        addHoseBib(on: root)
        addShadeCloth(on: root)
        addToolPegs(on: root)
        addWaterButt(on: root)
        polishGreenhouseMaterials(on: root)
    }

    // MARK: - Glass bay

    /// Soft greenhouse glass bay frame.
    private static func addGlassBay(on root: SCNNode) {
        if root.childNode(withName: "htGlassBay", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGlassBay"
        let p = WorldCoords3D.place(.gardenPlots)
        let bay = GeometryKit3D.greenhouseBay()
        bay.position = SCNVector3(p.x + 5.0, 0, p.z - 3.0)
        group.addChildNode(bay)
        root.addChildNode(group)
    }

    // MARK: - Potting benches

    /// Soft potting benches with soil trays.
    private static func addPottingBenches(on root: SCNNode) {
        if root.childNode(withName: "htPottingBenches", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPottingBenches"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let bench = GeometryKit3D.pottingBench()
            bench.position = SCNVector3(p.x + 3.5 + Float(i) * 2.2, 0, p.z - 1.5)
            group.addChildNode(bench)
        }
        root.addChildNode(group)
    }

    // MARK: - Seedling trays

    /// Soft seedling trays on benches.
    private static func addSeedlingTrays(on root: SCNNode) {
        if root.childNode(withName: "htSeedlingTrays", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSeedlingTrays"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let tray = GeometryKit3D.seedlingTray()
            tray.position = SCNVector3(p.x + 3.2 + Float(i) * 0.7, 0.95, p.z - 1.5)
            group.addChildNode(tray)
        }
        root.addChildNode(group)
    }

    // MARK: - Misters

    /// Soft mist posts with haze cards.
    private static func addMisterPosts(on root: SCNNode) {
        if root.childNode(withName: "htMisterPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMisterPosts"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let mister = GeometryKit3D.misterPost()
            mister.position = SCNVector3(p.x + 4.0 + Float(i) * 1.5, 0, p.z - 3.5)
            group.addChildNode(mister)
        }
        root.addChildNode(group)
    }

    // MARK: - Hose bib

    /// Soft wall hose bib.
    private static func addHoseBib(on root: SCNNode) {
        if root.childNode(withName: "htHoseBib", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseBib"
        let p = WorldCoords3D.place(.gardenPlots)
        let bib = GeometryKit3D.hoseBib()
        bib.position = SCNVector3(p.x + 2.5, 0.8, p.z - 3.2)
        group.addChildNode(bib)
        root.addChildNode(group)
    }

    // MARK: - Shade cloth

    /// Soft shade-cloth ribbon over bay.
    private static func addShadeCloth(on root: SCNNode) {
        if root.childNode(withName: "htShadeCloth", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShadeCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let cloth = GeometryKit3D.shadeCloth()
        cloth.position = SCNVector3(p.x + 5.0, 2.6, p.z - 3.0)
        group.addChildNode(cloth)
        root.addChildNode(group)
    }

    // MARK: - Tool pegs

    /// Soft garden tool peg rail.
    private static func addToolPegs(on root: SCNNode) {
        if root.childNode(withName: "htGHToolPegs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGHToolPegs"
        let p = WorldCoords3D.place(.gardenPlots)
        let pegs = GeometryKit3D.gardenToolPegs()
        pegs.position = SCNVector3(p.x + 6.5, 1.4, p.z - 2.0)
        group.addChildNode(pegs)
        root.addChildNode(group)
    }

    // MARK: - Water butt

    /// Soft rain barrel / water butt.
    private static func addWaterButt(on root: SCNNode) {
        if root.childNode(withName: "htWaterButt", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterButt"
        let p = WorldCoords3D.place(.gardenPlots)
        let butt = GeometryKit3D.waterButt()
        butt.position = SCNVector3(p.x + 7.0, 0, p.z - 3.5)
        group.addChildNode(butt)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft glass + wood — bright HT greens, no harsh black frames.
    private static func polishGreenhouseMaterials(on root: SCNNode) {
        let names = [
            "htGlassBay", "htPottingBenches", "htSeedlingTrays", "htMisterPosts",
            "htHoseBib", "htShadeCloth", "htGHToolPegs", "htWaterButt",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("glass") {
                        mat.transparency = 0.45
                        mat.roughness.contents = NSNumber(value: 0.15)
                    } else if n.contains("plant") || n.contains("seed") || n.contains("foliage") {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
