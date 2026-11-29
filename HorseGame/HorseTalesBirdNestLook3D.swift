import SceneKit
import UIKit

/// Soft HT BirdNest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBirdNestLook3D {

    static func applyAll(on root: SCNNode) {
        addNestCup(on: root)
        addNestTwigs(on: root)
        addNestEggs(on: root)
        addNestBranch(on: root)
        addNestFeathers(on: root)
        addNestMoss(on: root)
        addNestLeaves(on: root)
        addNestBird(on: root)
        addNestBerries(on: root)
        addNestCloth(on: root)
        addNestBase(on: root)
        addNestShadow(on: root)
        polishBirdNestMaterials(on: root)
    }

    private static func addNestCup(on root: SCNNode) {
        if root.childNode(withName: "htNestCup", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestCup"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.birdNestCup()
        c.position = SCNVector3(p.x + 0.5, 0.9, p.z + 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addNestTwigs(on root: SCNNode) {
        if root.childNode(withName: "htNestTwigs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestTwigs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let t = GeometryKit3D.birdNestTwig(index: i)
            t.position = SCNVector3(p.x + 0.45 + Float(i) * 0.03, 0.92, p.z + 0.3)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addNestEggs(on root: SCNNode) {
        if root.childNode(withName: "htNestEggs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestEggs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let e = GeometryKit3D.birdNestEgg(index: i)
            e.position = SCNVector3(p.x + 0.45 + Float(i) * 0.05, 0.95, p.z + 0.3)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addNestBranch(on root: SCNNode) {
        if root.childNode(withName: "htNestBranch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestBranch"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.birdNestBranch()
        b.position = SCNVector3(p.x + 0.3, 0.7, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addNestFeathers(on root: SCNNode) {
        if root.childNode(withName: "htNestFeathers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestFeathers"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let f = GeometryKit3D.birdNestFeather(index: i)
            f.position = SCNVector3(p.x + 0.55 + Float(i) * 0.06, 0.88, p.z + 0.4)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addNestMoss(on root: SCNNode) {
        if root.childNode(withName: "htNestMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let m = GeometryKit3D.birdNestMoss(index: i)
            m.position = SCNVector3(p.x + 0.4 + Float(i) * 0.08, 0.88, p.z + 0.25)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addNestLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNestLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let l = GeometryKit3D.birdNestLeaf(index: i)
            l.position = SCNVector3(p.x + 0.5 + Float(i) * 0.07, 0.85, p.z + 0.2)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addNestBird(on root: SCNNode) {
        if root.childNode(withName: "htNestBird", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestBird"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.birdNestBird()
        b.position = SCNVector3(p.x + 0.6, 1.05, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addNestBerries(on root: SCNNode) {
        if root.childNode(withName: "htNestBerries", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestBerries"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let b = GeometryKit3D.birdNestBerry(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i) * 0.05, 0.85, p.z + 0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addNestCloth(on root: SCNNode) {
        if root.childNode(withName: "htNestCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.birdNestCloth()
        c.position = SCNVector3(p.x + 0.5, 0.05, p.z + 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addNestBase(on root: SCNNode) {
        if root.childNode(withName: "htNestBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.birdNestBase()
        b.position = SCNVector3(p.x + 0.5, 0.01, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addNestShadow(on root: SCNNode) {
        if root.childNode(withName: "htNestShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNestShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.birdNestShadow()
        sh.position = SCNVector3(p.x + 0.5, 0.005, p.z + 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishBirdNestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
