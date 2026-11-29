import SceneKit
import UIKit

/// Soft HT SoftLeadApronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadApronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLYBlooms(on: root)
        addCLYStems(on: root)
        addCLYLeaves(on: root)
        addCLYBees(on: root)
        addCLYDew(on: root)
        addCLYGrass(on: root)
        addCLYButterfly(on: root)
        addCLYStone(on: root)
        addCLYSoil(on: root)
        addCLYCloth(on: root)
        addCLYBase(on: root)
        addCLYShadow(on: root)
        polishSoftLeadApronMossCrestMaterials(on: root)
    }

    private static func addCLYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadApronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLYStems(on root: SCNNode) {
        if root.childNode(withName: "htCLYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadApronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadApronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLYBees(on root: SCNNode) {
        if root.childNode(withName: "htCLYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadApronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLYDew(on root: SCNNode) {
        if root.childNode(withName: "htCLYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadApronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadApronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadApronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLYStone(on root: SCNNode) {
        if root.childNode(withName: "htCLYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadApronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeadApronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeadApronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLYBase(on root: SCNNode) {
        if root.childNode(withName: "htCLYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeadApronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeadApronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadApronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
