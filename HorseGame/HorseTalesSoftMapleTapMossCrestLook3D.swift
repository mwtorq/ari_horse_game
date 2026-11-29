import SceneKit
import UIKit

/// Soft HT SoftMapleTapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMapleTapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXeqBlooms(on: root)
        addXeqStems(on: root)
        addXeqLeaves(on: root)
        addXeqBees(on: root)
        addXeqDew(on: root)
        addXeqGrass(on: root)
        addXeqButterfly(on: root)
        addXeqStone(on: root)
        addXeqSoil(on: root)
        addXeqCloth(on: root)
        addXeqBase(on: root)
        addXeqShadow(on: root)
        polishSoftMapleTapMossCrestMaterials(on: root)
    }

    private static func addXeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMapleTapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXeqStems(on root: SCNNode) {
        if root.childNode(withName: "htXeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMapleTapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMapleTapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXeqBees(on root: SCNNode) {
        if root.childNode(withName: "htXeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMapleTapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXeqDew(on root: SCNNode) {
        if root.childNode(withName: "htXeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMapleTapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htXeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMapleTapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMapleTapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXeqStone(on root: SCNNode) {
        if root.childNode(withName: "htXeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMapleTapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htXeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMapleTapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htXeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMapleTapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXeqBase(on root: SCNNode) {
        if root.childNode(withName: "htXeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMapleTapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htXeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXeqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMapleTapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMapleTapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
