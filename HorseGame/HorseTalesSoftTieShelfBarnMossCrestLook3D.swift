import SceneKit
import UIKit

/// Soft HT SoftTieShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILSBlooms(on: root)
        addILSStems(on: root)
        addILSLeaves(on: root)
        addILSBees(on: root)
        addILSDew(on: root)
        addILSGrass(on: root)
        addILSButterfly(on: root)
        addILSStone(on: root)
        addILSSoil(on: root)
        addILSCloth(on: root)
        addILSBase(on: root)
        addILSShadow(on: root)
        polishSoftTieShelfBarnMossCrestMaterials(on: root)
    }

    private static func addILSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILSStems(on root: SCNNode) {
        if root.childNode(withName: "htILSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILSBees(on root: SCNNode) {
        if root.childNode(withName: "htILSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILSDew(on root: SCNNode) {
        if root.childNode(withName: "htILSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILSGrass(on root: SCNNode) {
        if root.childNode(withName: "htILSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILSStone(on root: SCNNode) {
        if root.childNode(withName: "htILSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILSSoil(on root: SCNNode) {
        if root.childNode(withName: "htILSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILSCloth(on root: SCNNode) {
        if root.childNode(withName: "htILSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILSBase(on root: SCNNode) {
        if root.childNode(withName: "htILSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILSShadow(on root: SCNNode) {
        if root.childNode(withName: "htILSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
