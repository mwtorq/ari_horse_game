import SceneKit
import UIKit

/// Soft HT SeedPacket accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSeedPacketLook3D {

    static func applyAll(on root: SCNNode) {
        addSeedPackets(on: root)
        addSeedBox(on: root)
        addSeedGrains(on: root)
        addSeedTray(on: root)
        addSeedLabel(on: root)
        addSeedScoop(on: root)
        addSeedPots(on: root)
        addSeedCloth(on: root)
        addSeedMarkers(on: root)
        addSeedBag(on: root)
        addSeedBase(on: root)
        addSeedShadow(on: root)
        polishSeedPacketMaterials(on: root)
    }

    private static func addSeedPackets(on root: SCNNode) {
        if root.childNode(withName: "htSeedPackets", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedPackets"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let pk = GeometryKit3D.seedPacketBody(index: i)
            pk.position = SCNVector3(p.x + 1.0 + Float(i) * 0.08, 0.2, p.z - 0.4)
            pk.eulerAngles.y = Float(i) * 0.1
            group.addChildNode(pk)
        }
        root.addChildNode(group)
    }

    private static func addSeedBox(on root: SCNNode) {
        if root.childNode(withName: "htSeedBox", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedBox"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.seedPacketBox()
        b.position = SCNVector3(p.x + 1.15, 0.12, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSeedGrains(on root: SCNNode) {
        if root.childNode(withName: "htSeedGrains", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedGrains"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<6 {
            let s = GeometryKit3D.seedPacketSeeds(index: i)
            s.position = SCNVector3(p.x + 1.0 + Float(i) * 0.05, 0.08, p.z - 0.3)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addSeedTray(on root: SCNNode) {
        if root.childNode(withName: "htSeedTray", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedTray"
        let p = WorldCoords3D.place(.frankGarden)
        let t = GeometryKit3D.seedPacketTray()
        t.position = SCNVector3(p.x + 1.15, 0.05, p.z - 0.4)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addSeedLabel(on root: SCNNode) {
        if root.childNode(withName: "htSeedLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedLabel"
        let p = WorldCoords3D.place(.frankGarden)
        let lab = GeometryKit3D.seedPacketLabel()
        lab.position = SCNVector3(p.x + 1.15, 0.25, p.z - 0.28)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addSeedScoop(on root: SCNNode) {
        if root.childNode(withName: "htSeedScoop", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedScoop"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.seedPacketScoop()
        s.position = SCNVector3(p.x + 1.35, 0.15, p.z - 0.35)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addSeedPots(on root: SCNNode) {
        if root.childNode(withName: "htSeedPots", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedPots"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let pot = GeometryKit3D.seedPacketPot(index: i)
            pot.position = SCNVector3(p.x + 0.9 + Float(i) * 0.15, 0.1, p.z - 0.55)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    private static func addSeedCloth(on root: SCNNode) {
        if root.childNode(withName: "htSeedCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.seedPacketCloth()
        c.position = SCNVector3(p.x + 1.15, 0.08, p.z - 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addSeedMarkers(on root: SCNNode) {
        if root.childNode(withName: "htSeedMarkers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedMarkers"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let m = GeometryKit3D.seedPacketMarker(index: i)
            m.position = SCNVector3(p.x + 0.95 + Float(i) * 0.12, 0.15, p.z - 0.55)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addSeedBag(on root: SCNNode) {
        if root.childNode(withName: "htSeedBag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedBag"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.seedPacketBag()
        b.position = SCNVector3(p.x + 1.4, 0.1, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSeedBase(on root: SCNNode) {
        if root.childNode(withName: "htSeedBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.seedPacketBase()
        b.position = SCNVector3(p.x + 1.15, 0.01, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSeedShadow(on root: SCNNode) {
        if root.childNode(withName: "htSeedShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeedShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.seedPacketShadow()
        sh.position = SCNVector3(p.x + 1.15, 0.005, p.z - 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishSeedPacketMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
