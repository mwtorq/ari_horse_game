import SceneKit
import UIKit

/// Soft HT SoftPoloWrapHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoloWrapHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBMBlooms(on: root)
        addFBMStems(on: root)
        addFBMLeaves(on: root)
        addFBMBees(on: root)
        addFBMDew(on: root)
        addFBMGrass(on: root)
        addFBMButterfly(on: root)
        addFBMStone(on: root)
        addFBMSoil(on: root)
        addFBMCloth(on: root)
        addFBMBase(on: root)
        addFBMShadow(on: root)
        polishSoftPoloWrapHoofMossCrestMaterials(on: root)
    }

    private static func addFBMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoloWrapHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBMStems(on root: SCNNode) {
        if root.childNode(withName: "htFBMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoloWrapHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoloWrapHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBMBees(on root: SCNNode) {
        if root.childNode(withName: "htFBMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoloWrapHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBMDew(on root: SCNNode) {
        if root.childNode(withName: "htFBMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoloWrapHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoloWrapHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoloWrapHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBMStone(on root: SCNNode) {
        if root.childNode(withName: "htFBMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoloWrapHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoloWrapHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoloWrapHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBMBase(on root: SCNNode) {
        if root.childNode(withName: "htFBMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoloWrapHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoloWrapHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoloWrapHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
