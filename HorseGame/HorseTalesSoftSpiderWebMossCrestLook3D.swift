import SceneKit
import UIKit

/// Soft HT SoftSpiderWebMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpiderWebMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGLBlooms(on: root)
        addBGLStems(on: root)
        addBGLLeaves(on: root)
        addBGLBees(on: root)
        addBGLDew(on: root)
        addBGLGrass(on: root)
        addBGLButterfly(on: root)
        addBGLStone(on: root)
        addBGLSoil(on: root)
        addBGLCloth(on: root)
        addBGLBase(on: root)
        addBGLShadow(on: root)
        polishSoftSpiderWebMossCrestMaterials(on: root)
    }

    private static func addBGLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpiderWebMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGLStems(on root: SCNNode) {
        if root.childNode(withName: "htBGLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpiderWebMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpiderWebMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGLBees(on root: SCNNode) {
        if root.childNode(withName: "htBGLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpiderWebMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGLDew(on root: SCNNode) {
        if root.childNode(withName: "htBGLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpiderWebMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpiderWebMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpiderWebMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGLStone(on root: SCNNode) {
        if root.childNode(withName: "htBGLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpiderWebMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpiderWebMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpiderWebMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGLBase(on root: SCNNode) {
        if root.childNode(withName: "htBGLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpiderWebMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpiderWebMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpiderWebMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
