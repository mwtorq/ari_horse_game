import SceneKit
import UIKit

/// Soft HT bird feeder accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBirdFeederLook3D {

    static func applyAll(on root: SCNNode) {
        addHopper(on: root)
        addTray(on: root)
        addSeed(on: root)
        addRoof(on: root)
        addPole(on: root)
        addBirds(on: root)
        addSquirrel(on: root)
        addPerch(on: root)
        addBaffle(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishBirdFeederMaterials(on: root)
    }

    private static func addHopper(on root: SCNNode) {
        if root.childNode(withName: "htFeedHopper", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedHopper"
        let p = WorldCoords3D.place(.lawn)
        let h = GeometryKit3D.birdFeederHopper()
        h.position = SCNVector3(p.x + 1.5, 1.3, p.z + 2.0)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addTray(on root: SCNNode) {
        if root.childNode(withName: "htFeedTray", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedTray"
        let p = WorldCoords3D.place(.lawn)
        let t = GeometryKit3D.birdFeederTray()
        t.position = SCNVector3(p.x + 1.5, 1.1, p.z + 2.0)
        group.addChildNode(t); root.addChildNode(group)
    }

    private static func addSeed(on root: SCNNode) {
        if root.childNode(withName: "htFeedSeed", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedSeed"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let s = GeometryKit3D.birdFeederSeed(index: i)
            s.position = SCNVector3(p.x + 1.35 + Float(i) * 0.1, 1.15, p.z + 2.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addRoof(on root: SCNNode) {
        if root.childNode(withName: "htFeedRoof", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedRoof"
        let p = WorldCoords3D.place(.lawn)
        let r = GeometryKit3D.birdFeederRoof()
        r.position = SCNVector3(p.x + 1.5, 1.65, p.z + 2.0)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addPole(on root: SCNNode) {
        if root.childNode(withName: "htFeedPole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedPole"
        let p = WorldCoords3D.place(.lawn)
        let pole = GeometryKit3D.birdFeederPole()
        pole.position = SCNVector3(p.x + 1.5, 0, p.z + 2.0)
        group.addChildNode(pole); root.addChildNode(group)
    }

    private static func addBirds(on root: SCNNode) {
        if root.childNode(withName: "htFeedBirds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedBirds"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.birdFeederBird(index: i)
            b.position = SCNVector3(p.x + 1.3 + Float(i) * 0.2, 1.2, p.z + 2.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addSquirrel(on root: SCNNode) {
        if root.childNode(withName: "htFeedSquirrel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedSquirrel"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.birdFeederSquirrel()
        s.position = SCNVector3(p.x + 1.8, 0.15, p.z + 1.8)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addPerch(on root: SCNNode) {
        if root.childNode(withName: "htFeedPerch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedPerch"
        let p = WorldCoords3D.place(.lawn)
        let perch = GeometryKit3D.birdFeederPerch()
        perch.position = SCNVector3(p.x + 1.5, 1.15, p.z + 2.2)
        group.addChildNode(perch); root.addChildNode(group)
    }

    private static func addBaffle(on root: SCNNode) {
        if root.childNode(withName: "htFeedBaffle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedBaffle"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.birdFeederBaffle()
        b.position = SCNVector3(p.x + 1.5, 0.6, p.z + 2.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htFeedPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedPath"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.birdFeederPath(index: i)
            s.position = SCNVector3(p.x + 1.2 + Float(i) * 0.4, 0, p.z + 2.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htFeedBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.birdFeederBase()
        b.position = SCNVector3(p.x + 1.5, 0, p.z + 2.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htFeedShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeedShadow"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.birdFeederShadow()
        s.position = SCNVector3(p.x + 1.5, 0.01, p.z + 2.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishBirdFeederMaterials(on root: SCNNode) {
        let prefixes = ["htFeed"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.85 }
                mat.metalness.contents = 0.05
            }
        }
    }
}
