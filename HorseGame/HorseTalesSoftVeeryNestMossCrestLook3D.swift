import SceneKit
import UIKit

/// Soft HT SoftVeeryNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVeeryNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIIBlooms(on: root)
        addBIIStems(on: root)
        addBIILeaves(on: root)
        addBIIBees(on: root)
        addBIIDew(on: root)
        addBIIGrass(on: root)
        addBIIButterfly(on: root)
        addBIIStone(on: root)
        addBIISoil(on: root)
        addBIICloth(on: root)
        addBIIBase(on: root)
        addBIIShadow(on: root)
        polishSoftVeeryNestMossCrestMaterials(on: root)
    }

    private static func addBIIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVeeryNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIIStems(on root: SCNNode) {
        if root.childNode(withName: "htBIIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVeeryNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVeeryNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIIBees(on root: SCNNode) {
        if root.childNode(withName: "htBIIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVeeryNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIIDew(on root: SCNNode) {
        if root.childNode(withName: "htBIIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVeeryNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVeeryNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVeeryNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIIStone(on root: SCNNode) {
        if root.childNode(withName: "htBIIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVeeryNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIISoil(on root: SCNNode) {
        if root.childNode(withName: "htBIISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVeeryNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIICloth(on root: SCNNode) {
        if root.childNode(withName: "htBIICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVeeryNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIIBase(on root: SCNNode) {
        if root.childNode(withName: "htBIIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVeeryNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVeeryNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVeeryNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
