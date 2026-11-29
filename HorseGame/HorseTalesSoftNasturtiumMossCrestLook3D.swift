import SceneKit
import UIKit

/// Soft HT SoftNasturtiumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNasturtiumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFcqBlooms(on: root)
        addFcqStems(on: root)
        addFcqLeaves(on: root)
        addFcqBees(on: root)
        addFcqDew(on: root)
        addFcqGrass(on: root)
        addFcqButterfly(on: root)
        addFcqStone(on: root)
        addFcqSoil(on: root)
        addFcqCloth(on: root)
        addFcqBase(on: root)
        addFcqShadow(on: root)
        polishSoftNasturtiumMossCrestMaterials(on: root)
    }

    private static func addFcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNasturtiumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFcqStems(on root: SCNNode) {
        if root.childNode(withName: "htFcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNasturtiumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNasturtiumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFcqBees(on root: SCNNode) {
        if root.childNode(withName: "htFcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNasturtiumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFcqDew(on root: SCNNode) {
        if root.childNode(withName: "htFcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNasturtiumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htFcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNasturtiumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNasturtiumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFcqStone(on root: SCNNode) {
        if root.childNode(withName: "htFcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNasturtiumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htFcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNasturtiumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htFcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNasturtiumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFcqBase(on root: SCNNode) {
        if root.childNode(withName: "htFcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNasturtiumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htFcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFcqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNasturtiumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNasturtiumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
