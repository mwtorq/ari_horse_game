import SceneKit
import UIKit

/// Soft HT SoftBulrushBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBulrushBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANSBlooms(on: root)
        addANSStems(on: root)
        addANSLeaves(on: root)
        addANSBees(on: root)
        addANSDew(on: root)
        addANSGrass(on: root)
        addANSButterfly(on: root)
        addANSStone(on: root)
        addANSSoil(on: root)
        addANSCloth(on: root)
        addANSBase(on: root)
        addANSShadow(on: root)
        polishSoftBulrushBedMossCrestMaterials(on: root)
    }

    private static func addANSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBulrushBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANSStems(on root: SCNNode) {
        if root.childNode(withName: "htANSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBulrushBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBulrushBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANSBees(on root: SCNNode) {
        if root.childNode(withName: "htANSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBulrushBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANSDew(on root: SCNNode) {
        if root.childNode(withName: "htANSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBulrushBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANSGrass(on root: SCNNode) {
        if root.childNode(withName: "htANSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBulrushBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBulrushBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANSStone(on root: SCNNode) {
        if root.childNode(withName: "htANSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBulrushBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANSSoil(on root: SCNNode) {
        if root.childNode(withName: "htANSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBulrushBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANSCloth(on root: SCNNode) {
        if root.childNode(withName: "htANSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBulrushBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANSBase(on root: SCNNode) {
        if root.childNode(withName: "htANSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBulrushBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANSShadow(on root: SCNNode) {
        if root.childNode(withName: "htANSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBulrushBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBulrushBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
