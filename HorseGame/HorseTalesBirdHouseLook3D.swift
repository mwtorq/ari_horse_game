import SceneKit
import UIKit

/// Soft HT birdhouse accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBirdHouseLook3D {

    static func applyAll(on root: SCNNode) {
        addHouse(on: root)
        addRoof(on: root)
        addHole(on: root)
        addPerch(on: root)
        addPole(on: root)
        addBirds(on: root)
        addNest(on: root)
        addFlowers(on: root)
        addLadder(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishBirdHouseMaterials(on: root)
    }

    private static func addHouse(on root: SCNNode) {
        if root.childNode(withName: "htBirdHouse", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdHouse"
        let p = WorldCoords3D.place(.lawn)
        let h = GeometryKit3D.birdHouseBody()
        h.position = SCNVector3(p.x - 2.0, 1.4, p.z + 0.5)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addRoof(on root: SCNNode) {
        if root.childNode(withName: "htBirdRoof", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdRoof"
        let p = WorldCoords3D.place(.lawn)
        let r = GeometryKit3D.birdHouseRoof()
        r.position = SCNVector3(p.x - 2.0, 1.75, p.z + 0.5)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addHole(on root: SCNNode) {
        if root.childNode(withName: "htBirdHole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdHole"
        let p = WorldCoords3D.place(.lawn)
        let h = GeometryKit3D.birdHouseHole()
        h.position = SCNVector3(p.x - 2.0, 1.5, p.z + 0.65)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addPerch(on root: SCNNode) {
        if root.childNode(withName: "htBirdPerch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdPerch"
        let p = WorldCoords3D.place(.lawn)
        let perch = GeometryKit3D.birdHousePerch()
        perch.position = SCNVector3(p.x - 2.0, 1.4, p.z + 0.7)
        group.addChildNode(perch); root.addChildNode(group)
    }

    private static func addPole(on root: SCNNode) {
        if root.childNode(withName: "htBirdPole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdPole"
        let p = WorldCoords3D.place(.lawn)
        let pole = GeometryKit3D.birdHousePole()
        pole.position = SCNVector3(p.x - 2.0, 0, p.z + 0.5)
        group.addChildNode(pole); root.addChildNode(group)
    }

    private static func addBirds(on root: SCNNode) {
        if root.childNode(withName: "htBirdBirds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdBirds"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.birdHouseBird(index: i)
            b.position = SCNVector3(p.x - 1.9 + Float(i) * 0.2, 1.85 + Float(i) * 0.1, p.z + 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addNest(on root: SCNNode) {
        if root.childNode(withName: "htBirdNest", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdNest"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.birdHouseNest()
        n.position = SCNVector3(p.x - 1.6, 0.05, p.z + 0.7)
        group.addChildNode(n); root.addChildNode(group)
    }

    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htBirdFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdFlowers"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let f = GeometryKit3D.birdHouseFlower(index: i)
            f.position = SCNVector3(p.x - 2.3 + Float(i) * 0.2, 0, p.z + 0.3)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addLadder(on root: SCNNode) {
        if root.childNode(withName: "htBirdLadder", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdLadder"
        let p = WorldCoords3D.place(.lawn)
        let l = GeometryKit3D.birdHouseLadder()
        l.position = SCNVector3(p.x - 1.75, 0.5, p.z + 0.5)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htBirdPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdPath"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.birdHousePath(index: i)
            s.position = SCNVector3(p.x - 2.3 + Float(i) * 0.4, 0, p.z + 0.9)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htBirdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.birdHouseBase()
        b.position = SCNVector3(p.x - 2.0, 0, p.z + 0.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htBirdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBirdShadow"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.birdHouseShadow()
        s.position = SCNVector3(p.x - 2.0, 0.01, p.z + 0.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishBirdHouseMaterials(on root: SCNNode) {
        let prefixes = ["htBird"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.9 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
