import SceneKit
import UIKit

/// Soft HT SoftLeadHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASUBlooms(on: root)
        addASUStems(on: root)
        addASULeaves(on: root)
        addASUBees(on: root)
        addASUDew(on: root)
        addASUGrass(on: root)
        addASUButterfly(on: root)
        addASUStone(on: root)
        addASUSoil(on: root)
        addASUCloth(on: root)
        addASUBase(on: root)
        addASUShadow(on: root)
        polishSoftLeadHookMossCrestMaterials(on: root)
    }

    private static func addASUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASUStems(on root: SCNNode) {
        if root.childNode(withName: "htASUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASULeaves(on root: SCNNode) {
        if root.childNode(withName: "htASULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASUBees(on root: SCNNode) {
        if root.childNode(withName: "htASUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASUDew(on root: SCNNode) {
        if root.childNode(withName: "htASUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASUGrass(on root: SCNNode) {
        if root.childNode(withName: "htASUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASUStone(on root: SCNNode) {
        if root.childNode(withName: "htASUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASUSoil(on root: SCNNode) {
        if root.childNode(withName: "htASUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLeadHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASUCloth(on root: SCNNode) {
        if root.childNode(withName: "htASUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLeadHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASUBase(on root: SCNNode) {
        if root.childNode(withName: "htASUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLeadHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASUShadow(on root: SCNNode) {
        if root.childNode(withName: "htASUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLeadHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
