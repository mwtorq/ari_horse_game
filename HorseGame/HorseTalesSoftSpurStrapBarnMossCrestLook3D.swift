import SceneKit
import UIKit

/// Soft HT SoftSpurStrapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurStrapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLNBlooms(on: root)
        addFLNStems(on: root)
        addFLNLeaves(on: root)
        addFLNBees(on: root)
        addFLNDew(on: root)
        addFLNGrass(on: root)
        addFLNButterfly(on: root)
        addFLNStone(on: root)
        addFLNSoil(on: root)
        addFLNCloth(on: root)
        addFLNBase(on: root)
        addFLNShadow(on: root)
        polishSoftSpurStrapBarnMossCrestMaterials(on: root)
    }

    private static func addFLNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurStrapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLNStems(on root: SCNNode) {
        if root.childNode(withName: "htFLNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurStrapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurStrapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLNBees(on root: SCNNode) {
        if root.childNode(withName: "htFLNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurStrapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLNDew(on root: SCNNode) {
        if root.childNode(withName: "htFLNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurStrapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurStrapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurStrapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLNStone(on root: SCNNode) {
        if root.childNode(withName: "htFLNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurStrapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurStrapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurStrapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLNBase(on root: SCNNode) {
        if root.childNode(withName: "htFLNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurStrapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurStrapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurStrapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
