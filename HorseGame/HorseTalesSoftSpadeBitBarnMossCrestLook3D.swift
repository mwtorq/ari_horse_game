import SceneKit
import UIKit

/// Soft HT SoftSpadeBitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpadeBitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIHBlooms(on: root)
        addFIHStems(on: root)
        addFIHLeaves(on: root)
        addFIHBees(on: root)
        addFIHDew(on: root)
        addFIHGrass(on: root)
        addFIHButterfly(on: root)
        addFIHStone(on: root)
        addFIHSoil(on: root)
        addFIHCloth(on: root)
        addFIHBase(on: root)
        addFIHShadow(on: root)
        polishSoftSpadeBitBarnMossCrestMaterials(on: root)
    }

    private static func addFIHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpadeBitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIHStems(on root: SCNNode) {
        if root.childNode(withName: "htFIHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpadeBitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpadeBitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIHBees(on root: SCNNode) {
        if root.childNode(withName: "htFIHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpadeBitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIHDew(on root: SCNNode) {
        if root.childNode(withName: "htFIHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpadeBitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpadeBitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpadeBitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIHStone(on root: SCNNode) {
        if root.childNode(withName: "htFIHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpadeBitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpadeBitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpadeBitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIHBase(on root: SCNNode) {
        if root.childNode(withName: "htFIHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpadeBitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpadeBitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpadeBitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
