import SceneKit
import UIKit

/// Soft HT SoftRosetteSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRVBlooms(on: root)
        addIRVStems(on: root)
        addIRVLeaves(on: root)
        addIRVBees(on: root)
        addIRVDew(on: root)
        addIRVGrass(on: root)
        addIRVButterfly(on: root)
        addIRVStone(on: root)
        addIRVSoil(on: root)
        addIRVCloth(on: root)
        addIRVBase(on: root)
        addIRVShadow(on: root)
        polishSoftRosetteSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIRVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRVStems(on root: SCNNode) {
        if root.childNode(withName: "htIRVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRVBees(on root: SCNNode) {
        if root.childNode(withName: "htIRVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRVDew(on root: SCNNode) {
        if root.childNode(withName: "htIRVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRVStone(on root: SCNNode) {
        if root.childNode(withName: "htIRVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRVBase(on root: SCNNode) {
        if root.childNode(withName: "htIRVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
