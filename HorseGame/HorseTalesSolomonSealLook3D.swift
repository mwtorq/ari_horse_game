import SceneKit
import UIKit

/// Soft HT SolomonSeal accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSolomonSealLook3D {

    static func applyAll(on root: SCNNode) {
        addSmsBlooms(on: root)
        addSmsStems(on: root)
        addSmsLeaves(on: root)
        addSmsBees(on: root)
        addSmsDew(on: root)
        addSmsGrass(on: root)
        addSmsButterfly(on: root)
        addSmsStone(on: root)
        addSmsSoil(on: root)
        addSmsCloth(on: root)
        addSmsBase(on: root)
        addSmsShadow(on: root)
        polishSolomonSealMaterials(on: root)
    }

    private static func addSmsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.solomonSealBloom(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.16, p.z + -0.45 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmsStems(on root: SCNNode) {
        if root.childNode(withName: "htSmsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.solomonSealStem(index: i)
            st.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.08, p.z + -0.45 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.solomonSealLeaf(index: i)
            l.position = SCNVector3(p.x + 0.65 + Float(i) * 0.12, 0.19, p.z + -0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmsBees(on root: SCNNode) {
        if root.childNode(withName: "htSmsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.solomonSealBee(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.12, 0.26, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmsDew(on root: SCNNode) {
        if root.childNode(withName: "htSmsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.solomonSealDew(index: i)
            d.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.09, p.z + -0.4)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmsGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.solomonSealGrass(index: i)
            g.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.18, p.z + -0.55)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.solomonSealButterfly(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.2, 0.32, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmsStone(on root: SCNNode) {
        if root.childNode(withName: "htSmsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.solomonSealStone(index: i)
            st.position = SCNVector3(p.x + 0.55 + Float(i) * 0.18, 0.05, p.z + -0.3)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmsSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.solomonSealSoil()
        so.position = SCNVector3(p.x + 0.85, 0.03, p.z + -0.4)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSmsCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.solomonSealCloth()
        c.position = SCNVector3(p.x + 0.85, 0.04, p.z + -0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSmsBase(on root: SCNNode) {
        if root.childNode(withName: "htSmsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.solomonSealBase()
        b.position = SCNVector3(p.x + 0.85, 0.01, p.z + -0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSmsShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmsShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.solomonSealShadow()
        sh.position = SCNVector3(p.x + 0.85, 0.005, p.z + -0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSolomonSealMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
