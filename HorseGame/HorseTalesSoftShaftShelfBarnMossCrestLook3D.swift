import SceneKit
import UIKit

/// Soft HT SoftShaftShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGLBlooms(on: root)
        addKGLStems(on: root)
        addKGLLeaves(on: root)
        addKGLBees(on: root)
        addKGLDew(on: root)
        addKGLGrass(on: root)
        addKGLButterfly(on: root)
        addKGLStone(on: root)
        addKGLSoil(on: root)
        addKGLCloth(on: root)
        addKGLBase(on: root)
        addKGLShadow(on: root)
        polishSoftShaftShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKGLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGLStems(on root: SCNNode) {
        if root.childNode(withName: "htKGLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGLBees(on root: SCNNode) {
        if root.childNode(withName: "htKGLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGLDew(on root: SCNNode) {
        if root.childNode(withName: "htKGLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGLStone(on root: SCNNode) {
        if root.childNode(withName: "htKGLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGLBase(on root: SCNNode) {
        if root.childNode(withName: "htKGLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
