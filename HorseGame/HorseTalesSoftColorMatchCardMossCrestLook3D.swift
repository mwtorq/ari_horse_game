import SceneKit
import UIKit

/// Soft HT SoftColorMatchCardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColorMatchCardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPLBlooms(on: root)
        addEPLStems(on: root)
        addEPLLeaves(on: root)
        addEPLBees(on: root)
        addEPLDew(on: root)
        addEPLGrass(on: root)
        addEPLButterfly(on: root)
        addEPLStone(on: root)
        addEPLSoil(on: root)
        addEPLCloth(on: root)
        addEPLBase(on: root)
        addEPLShadow(on: root)
        polishSoftColorMatchCardMossCrestMaterials(on: root)
    }

    private static func addEPLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softColorMatchCardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPLStems(on root: SCNNode) {
        if root.childNode(withName: "htEPLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softColorMatchCardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softColorMatchCardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPLBees(on root: SCNNode) {
        if root.childNode(withName: "htEPLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softColorMatchCardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPLDew(on root: SCNNode) {
        if root.childNode(withName: "htEPLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softColorMatchCardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softColorMatchCardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softColorMatchCardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPLStone(on root: SCNNode) {
        if root.childNode(withName: "htEPLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softColorMatchCardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softColorMatchCardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softColorMatchCardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPLBase(on root: SCNNode) {
        if root.childNode(withName: "htEPLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softColorMatchCardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softColorMatchCardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColorMatchCardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
