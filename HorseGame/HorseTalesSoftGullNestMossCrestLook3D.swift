import SceneKit
import UIKit

/// Soft HT SoftGullNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGullNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLSBlooms(on: root)
        addBLSStems(on: root)
        addBLSLeaves(on: root)
        addBLSBees(on: root)
        addBLSDew(on: root)
        addBLSGrass(on: root)
        addBLSButterfly(on: root)
        addBLSStone(on: root)
        addBLSSoil(on: root)
        addBLSCloth(on: root)
        addBLSBase(on: root)
        addBLSShadow(on: root)
        polishSoftGullNestMossCrestMaterials(on: root)
    }

    private static func addBLSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGullNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLSStems(on root: SCNNode) {
        if root.childNode(withName: "htBLSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGullNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGullNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLSBees(on root: SCNNode) {
        if root.childNode(withName: "htBLSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGullNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLSDew(on root: SCNNode) {
        if root.childNode(withName: "htBLSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGullNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGullNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGullNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLSStone(on root: SCNNode) {
        if root.childNode(withName: "htBLSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGullNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGullNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGullNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLSBase(on root: SCNNode) {
        if root.childNode(withName: "htBLSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGullNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGullNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGullNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
