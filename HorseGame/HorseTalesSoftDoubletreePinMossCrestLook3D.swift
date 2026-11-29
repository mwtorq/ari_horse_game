import SceneKit
import UIKit

/// Soft HT SoftDoubletreePinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoubletreePinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBOBlooms(on: root)
        addCBOStems(on: root)
        addCBOLeaves(on: root)
        addCBOBees(on: root)
        addCBODew(on: root)
        addCBOGrass(on: root)
        addCBOButterfly(on: root)
        addCBOStone(on: root)
        addCBOSoil(on: root)
        addCBOCloth(on: root)
        addCBOBase(on: root)
        addCBOShadow(on: root)
        polishSoftDoubletreePinMossCrestMaterials(on: root)
    }

    private static func addCBOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoubletreePinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBOStems(on root: SCNNode) {
        if root.childNode(withName: "htCBOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoubletreePinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoubletreePinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBOBees(on root: SCNNode) {
        if root.childNode(withName: "htCBOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoubletreePinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBODew(on root: SCNNode) {
        if root.childNode(withName: "htCBODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoubletreePinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoubletreePinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoubletreePinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBOStone(on root: SCNNode) {
        if root.childNode(withName: "htCBOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoubletreePinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDoubletreePinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDoubletreePinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBOBase(on root: SCNNode) {
        if root.childNode(withName: "htCBOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDoubletreePinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDoubletreePinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoubletreePinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
