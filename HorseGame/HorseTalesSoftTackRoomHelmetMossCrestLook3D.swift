import SceneKit
import UIKit

/// Soft HT SoftTackRoomHelmetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomHelmetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIABlooms(on: root)
        addHIAStems(on: root)
        addHIALeaves(on: root)
        addHIABees(on: root)
        addHIADew(on: root)
        addHIAGrass(on: root)
        addHIAButterfly(on: root)
        addHIAStone(on: root)
        addHIASoil(on: root)
        addHIACloth(on: root)
        addHIABase(on: root)
        addHIAShadow(on: root)
        polishSoftTackRoomHelmetMossCrestMaterials(on: root)
    }

    private static func addHIABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomHelmetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIAStems(on root: SCNNode) {
        if root.childNode(withName: "htHIAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomHelmetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomHelmetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIABees(on root: SCNNode) {
        if root.childNode(withName: "htHIABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomHelmetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIADew(on root: SCNNode) {
        if root.childNode(withName: "htHIADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomHelmetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomHelmetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomHelmetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIAStone(on root: SCNNode) {
        if root.childNode(withName: "htHIAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomHelmetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIASoil(on root: SCNNode) {
        if root.childNode(withName: "htHIASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomHelmetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIACloth(on root: SCNNode) {
        if root.childNode(withName: "htHIACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomHelmetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIABase(on root: SCNNode) {
        if root.childNode(withName: "htHIABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomHelmetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackRoomHelmetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomHelmetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
