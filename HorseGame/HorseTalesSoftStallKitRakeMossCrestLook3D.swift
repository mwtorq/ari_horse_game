import SceneKit
import UIKit

/// Soft HT SoftStallKitRakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitRakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIWBlooms(on: root)
        addHIWStems(on: root)
        addHIWLeaves(on: root)
        addHIWBees(on: root)
        addHIWDew(on: root)
        addHIWGrass(on: root)
        addHIWButterfly(on: root)
        addHIWStone(on: root)
        addHIWSoil(on: root)
        addHIWCloth(on: root)
        addHIWBase(on: root)
        addHIWShadow(on: root)
        polishSoftStallKitRakeMossCrestMaterials(on: root)
    }

    private static func addHIWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitRakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIWStems(on root: SCNNode) {
        if root.childNode(withName: "htHIWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitRakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitRakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIWBees(on root: SCNNode) {
        if root.childNode(withName: "htHIWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitRakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIWDew(on root: SCNNode) {
        if root.childNode(withName: "htHIWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitRakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitRakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitRakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIWStone(on root: SCNNode) {
        if root.childNode(withName: "htHIWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitRakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitRakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitRakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIWBase(on root: SCNNode) {
        if root.childNode(withName: "htHIWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitRakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitRakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitRakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
