import SceneKit
import UIKit

/// Soft HT SoftStandingWrapHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStandingWrapHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBLBlooms(on: root)
        addFBLStems(on: root)
        addFBLLeaves(on: root)
        addFBLBees(on: root)
        addFBLDew(on: root)
        addFBLGrass(on: root)
        addFBLButterfly(on: root)
        addFBLStone(on: root)
        addFBLSoil(on: root)
        addFBLCloth(on: root)
        addFBLBase(on: root)
        addFBLShadow(on: root)
        polishSoftStandingWrapHoofMossCrestMaterials(on: root)
    }

    private static func addFBLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStandingWrapHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBLStems(on root: SCNNode) {
        if root.childNode(withName: "htFBLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStandingWrapHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStandingWrapHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBLBees(on root: SCNNode) {
        if root.childNode(withName: "htFBLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStandingWrapHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBLDew(on root: SCNNode) {
        if root.childNode(withName: "htFBLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStandingWrapHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStandingWrapHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStandingWrapHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBLStone(on root: SCNNode) {
        if root.childNode(withName: "htFBLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStandingWrapHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStandingWrapHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStandingWrapHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBLBase(on root: SCNNode) {
        if root.childNode(withName: "htFBLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStandingWrapHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStandingWrapHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStandingWrapHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
