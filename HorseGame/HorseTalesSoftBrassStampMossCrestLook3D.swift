import SceneKit
import UIKit

/// Soft HT SoftBrassStampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrassStampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBNBlooms(on: root)
        addDBNStems(on: root)
        addDBNLeaves(on: root)
        addDBNBees(on: root)
        addDBNDew(on: root)
        addDBNGrass(on: root)
        addDBNButterfly(on: root)
        addDBNStone(on: root)
        addDBNSoil(on: root)
        addDBNCloth(on: root)
        addDBNBase(on: root)
        addDBNShadow(on: root)
        polishSoftBrassStampMossCrestMaterials(on: root)
    }

    private static func addDBNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrassStampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBNStems(on root: SCNNode) {
        if root.childNode(withName: "htDBNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrassStampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrassStampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBNBees(on root: SCNNode) {
        if root.childNode(withName: "htDBNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrassStampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBNDew(on root: SCNNode) {
        if root.childNode(withName: "htDBNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrassStampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrassStampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrassStampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBNStone(on root: SCNNode) {
        if root.childNode(withName: "htDBNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrassStampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrassStampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrassStampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBNBase(on root: SCNNode) {
        if root.childNode(withName: "htDBNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrassStampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrassStampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrassStampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
