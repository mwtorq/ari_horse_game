import SceneKit
import UIKit

/// Soft HT SoftCropSchoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropSchoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAFBlooms(on: root)
        addIAFStems(on: root)
        addIAFLeaves(on: root)
        addIAFBees(on: root)
        addIAFDew(on: root)
        addIAFGrass(on: root)
        addIAFButterfly(on: root)
        addIAFStone(on: root)
        addIAFSoil(on: root)
        addIAFCloth(on: root)
        addIAFBase(on: root)
        addIAFShadow(on: root)
        polishSoftCropSchoolMossCrestMaterials(on: root)
    }

    private static func addIAFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropSchoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAFStems(on root: SCNNode) {
        if root.childNode(withName: "htIAFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropSchoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropSchoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAFBees(on root: SCNNode) {
        if root.childNode(withName: "htIAFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropSchoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAFDew(on root: SCNNode) {
        if root.childNode(withName: "htIAFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropSchoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropSchoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropSchoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAFStone(on root: SCNNode) {
        if root.childNode(withName: "htIAFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropSchoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropSchoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropSchoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAFBase(on root: SCNNode) {
        if root.childNode(withName: "htIAFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropSchoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropSchoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropSchoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
