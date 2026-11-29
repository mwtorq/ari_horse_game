import SceneKit
import UIKit

/// Soft HT SoftCollarPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCollarPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXRBlooms(on: root)
        addBXRStems(on: root)
        addBXRLeaves(on: root)
        addBXRBees(on: root)
        addBXRDew(on: root)
        addBXRGrass(on: root)
        addBXRButterfly(on: root)
        addBXRStone(on: root)
        addBXRSoil(on: root)
        addBXRCloth(on: root)
        addBXRBase(on: root)
        addBXRShadow(on: root)
        polishSoftCollarPadMossCrestMaterials(on: root)
    }

    private static func addBXRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCollarPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXRStems(on root: SCNNode) {
        if root.childNode(withName: "htBXRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCollarPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCollarPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXRBees(on root: SCNNode) {
        if root.childNode(withName: "htBXRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCollarPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXRDew(on root: SCNNode) {
        if root.childNode(withName: "htBXRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCollarPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCollarPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCollarPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXRStone(on root: SCNNode) {
        if root.childNode(withName: "htBXRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCollarPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCollarPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCollarPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXRBase(on root: SCNNode) {
        if root.childNode(withName: "htBXRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCollarPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCollarPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCollarPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
