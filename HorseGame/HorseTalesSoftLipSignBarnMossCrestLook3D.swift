import SceneKit
import UIKit

/// Soft HT SoftLipSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLLBlooms(on: root)
        addKLLStems(on: root)
        addKLLLeaves(on: root)
        addKLLBees(on: root)
        addKLLDew(on: root)
        addKLLGrass(on: root)
        addKLLButterfly(on: root)
        addKLLStone(on: root)
        addKLLSoil(on: root)
        addKLLCloth(on: root)
        addKLLBase(on: root)
        addKLLShadow(on: root)
        polishSoftLipSignBarnMossCrestMaterials(on: root)
    }

    private static func addKLLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLLStems(on root: SCNNode) {
        if root.childNode(withName: "htKLLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLLBees(on root: SCNNode) {
        if root.childNode(withName: "htKLLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLLDew(on root: SCNNode) {
        if root.childNode(withName: "htKLLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLLStone(on root: SCNNode) {
        if root.childNode(withName: "htKLLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLLBase(on root: SCNNode) {
        if root.childNode(withName: "htKLLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
