import SceneKit
import UIKit

/// Soft HT SoftTraceClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTraceClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSDBlooms(on: root)
        addFSDStems(on: root)
        addFSDLeaves(on: root)
        addFSDBees(on: root)
        addFSDDew(on: root)
        addFSDGrass(on: root)
        addFSDButterfly(on: root)
        addFSDStone(on: root)
        addFSDSoil(on: root)
        addFSDCloth(on: root)
        addFSDBase(on: root)
        addFSDShadow(on: root)
        polishSoftTraceClipBarnMossCrestMaterials(on: root)
    }

    private static func addFSDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTraceClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSDStems(on root: SCNNode) {
        if root.childNode(withName: "htFSDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTraceClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTraceClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSDBees(on root: SCNNode) {
        if root.childNode(withName: "htFSDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTraceClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSDDew(on root: SCNNode) {
        if root.childNode(withName: "htFSDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTraceClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTraceClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTraceClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSDStone(on root: SCNNode) {
        if root.childNode(withName: "htFSDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTraceClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTraceClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTraceClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSDBase(on root: SCNNode) {
        if root.childNode(withName: "htFSDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTraceClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTraceClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTraceClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
