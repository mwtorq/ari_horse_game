import SceneKit
import UIKit

/// Soft HT SoftRuffleLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRuffleLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRufBlooms(on: root)
        addRufStems(on: root)
        addRufLeaves(on: root)
        addRufBees(on: root)
        addRufDew(on: root)
        addRufGrass(on: root)
        addRufButterfly(on: root)
        addRufStone(on: root)
        addRufSoil(on: root)
        addRufCloth(on: root)
        addRufBase(on: root)
        addRufShadow(on: root)
        polishSoftRuffleLichenCrestMaterials(on: root)
    }

    private static func addRufBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRufBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRuffleLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRufStems(on root: SCNNode) {
        if root.childNode(withName: "htRufStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRuffleLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRufLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRufLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRuffleLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRufBees(on root: SCNNode) {
        if root.childNode(withName: "htRufBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRuffleLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRufDew(on root: SCNNode) {
        if root.childNode(withName: "htRufDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRuffleLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRufGrass(on root: SCNNode) {
        if root.childNode(withName: "htRufGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRuffleLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRufButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRufButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRuffleLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRufStone(on root: SCNNode) {
        if root.childNode(withName: "htRufStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRuffleLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRufSoil(on root: SCNNode) {
        if root.childNode(withName: "htRufSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRuffleLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRufCloth(on root: SCNNode) {
        if root.childNode(withName: "htRufCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRuffleLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRufBase(on root: SCNNode) {
        if root.childNode(withName: "htRufBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRuffleLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRufShadow(on root: SCNNode) {
        if root.childNode(withName: "htRufShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRufShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRuffleLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRuffleLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
