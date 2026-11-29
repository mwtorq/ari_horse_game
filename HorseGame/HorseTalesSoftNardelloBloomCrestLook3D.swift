import SceneKit
import UIKit

/// Soft HT SoftNardelloBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNardelloBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXyyBlooms(on: root)
        addXyyStems(on: root)
        addXyyLeaves(on: root)
        addXyyBees(on: root)
        addXyyDew(on: root)
        addXyyGrass(on: root)
        addXyyButterfly(on: root)
        addXyyStone(on: root)
        addXyySoil(on: root)
        addXyyCloth(on: root)
        addXyyBase(on: root)
        addXyyShadow(on: root)
        polishSoftNardelloBloomCrestMaterials(on: root)
    }

    private static func addXyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyyBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNardelloBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyyStems(on root: SCNNode) {
        if root.childNode(withName: "htXyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyyStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNardelloBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyyLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNardelloBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXyyBees(on root: SCNNode) {
        if root.childNode(withName: "htXyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyyBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNardelloBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyyDew(on root: SCNNode) {
        if root.childNode(withName: "htXyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyyDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNardelloBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htXyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyyGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNardelloBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyyButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNardelloBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyyStone(on root: SCNNode) {
        if root.childNode(withName: "htXyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyyStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNardelloBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXyySoil(on root: SCNNode) {
        if root.childNode(withName: "htXyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyySoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNardelloBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htXyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyyCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNardelloBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyyBase(on root: SCNNode) {
        if root.childNode(withName: "htXyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyyBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNardelloBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htXyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyyShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNardelloBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNardelloBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
