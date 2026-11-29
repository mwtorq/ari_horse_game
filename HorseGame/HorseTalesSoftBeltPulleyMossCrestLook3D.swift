import SceneKit
import UIKit

/// Soft HT SoftBeltPulleyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeltPulleyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBXBlooms(on: root)
        addCBXStems(on: root)
        addCBXLeaves(on: root)
        addCBXBees(on: root)
        addCBXDew(on: root)
        addCBXGrass(on: root)
        addCBXButterfly(on: root)
        addCBXStone(on: root)
        addCBXSoil(on: root)
        addCBXCloth(on: root)
        addCBXBase(on: root)
        addCBXShadow(on: root)
        polishSoftBeltPulleyMossCrestMaterials(on: root)
    }

    private static func addCBXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeltPulleyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBXStems(on root: SCNNode) {
        if root.childNode(withName: "htCBXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeltPulleyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeltPulleyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBXBees(on root: SCNNode) {
        if root.childNode(withName: "htCBXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeltPulleyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBXDew(on root: SCNNode) {
        if root.childNode(withName: "htCBXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeltPulleyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeltPulleyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeltPulleyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBXStone(on root: SCNNode) {
        if root.childNode(withName: "htCBXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeltPulleyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeltPulleyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeltPulleyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBXBase(on root: SCNNode) {
        if root.childNode(withName: "htCBXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeltPulleyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBXShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeltPulleyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeltPulleyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
