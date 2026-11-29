import SceneKit
import UIKit

/// Soft HT SoftRimPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHSBlooms(on: root)
        addKHSStems(on: root)
        addKHSLeaves(on: root)
        addKHSBees(on: root)
        addKHSDew(on: root)
        addKHSGrass(on: root)
        addKHSButterfly(on: root)
        addKHSStone(on: root)
        addKHSSoil(on: root)
        addKHSCloth(on: root)
        addKHSBase(on: root)
        addKHSShadow(on: root)
        polishSoftRimPegBarnMossCrestMaterials(on: root)
    }

    private static func addKHSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHSStems(on root: SCNNode) {
        if root.childNode(withName: "htKHSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHSBees(on root: SCNNode) {
        if root.childNode(withName: "htKHSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHSDew(on root: SCNNode) {
        if root.childNode(withName: "htKHSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHSStone(on root: SCNNode) {
        if root.childNode(withName: "htKHSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHSBase(on root: SCNNode) {
        if root.childNode(withName: "htKHSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
