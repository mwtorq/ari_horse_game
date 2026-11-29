import SceneKit
import UIKit

/// Soft HT SoftShirtClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKRBlooms(on: root)
        addIKRStems(on: root)
        addIKRLeaves(on: root)
        addIKRBees(on: root)
        addIKRDew(on: root)
        addIKRGrass(on: root)
        addIKRButterfly(on: root)
        addIKRStone(on: root)
        addIKRSoil(on: root)
        addIKRCloth(on: root)
        addIKRBase(on: root)
        addIKRShadow(on: root)
        polishSoftShirtClockBarnMossCrestMaterials(on: root)
    }

    private static func addIKRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKRStems(on root: SCNNode) {
        if root.childNode(withName: "htIKRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKRBees(on root: SCNNode) {
        if root.childNode(withName: "htIKRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKRDew(on root: SCNNode) {
        if root.childNode(withName: "htIKRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKRStone(on root: SCNNode) {
        if root.childNode(withName: "htIKRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKRBase(on root: SCNNode) {
        if root.childNode(withName: "htIKRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShirtClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
