import SceneKit
import UIKit

/// Soft HT SoftShearwaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShearwaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMABlooms(on: root)
        addBMAStems(on: root)
        addBMALeaves(on: root)
        addBMABees(on: root)
        addBMADew(on: root)
        addBMAGrass(on: root)
        addBMAButterfly(on: root)
        addBMAStone(on: root)
        addBMASoil(on: root)
        addBMACloth(on: root)
        addBMABase(on: root)
        addBMAShadow(on: root)
        polishSoftShearwaterMossCrestMaterials(on: root)
    }

    private static func addBMABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShearwaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMAStems(on root: SCNNode) {
        if root.childNode(withName: "htBMAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShearwaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShearwaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMABees(on root: SCNNode) {
        if root.childNode(withName: "htBMABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShearwaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMADew(on root: SCNNode) {
        if root.childNode(withName: "htBMADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShearwaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShearwaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShearwaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMAStone(on root: SCNNode) {
        if root.childNode(withName: "htBMAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShearwaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMASoil(on root: SCNNode) {
        if root.childNode(withName: "htBMASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShearwaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMACloth(on root: SCNNode) {
        if root.childNode(withName: "htBMACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShearwaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMABase(on root: SCNNode) {
        if root.childNode(withName: "htBMABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShearwaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShearwaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShearwaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
