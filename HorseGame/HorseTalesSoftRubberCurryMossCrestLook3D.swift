import SceneKit
import UIKit

/// Soft HT SoftRubberCurryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRubberCurryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBXBlooms(on: root)
        addBBXStems(on: root)
        addBBXLeaves(on: root)
        addBBXBees(on: root)
        addBBXDew(on: root)
        addBBXGrass(on: root)
        addBBXButterfly(on: root)
        addBBXStone(on: root)
        addBBXSoil(on: root)
        addBBXCloth(on: root)
        addBBXBase(on: root)
        addBBXShadow(on: root)
        polishSoftRubberCurryMossCrestMaterials(on: root)
    }

    private static func addBBXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRubberCurryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBXStems(on root: SCNNode) {
        if root.childNode(withName: "htBBXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRubberCurryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRubberCurryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBXBees(on root: SCNNode) {
        if root.childNode(withName: "htBBXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRubberCurryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBXDew(on root: SCNNode) {
        if root.childNode(withName: "htBBXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRubberCurryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRubberCurryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRubberCurryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBXStone(on root: SCNNode) {
        if root.childNode(withName: "htBBXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRubberCurryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberCurryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberCurryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBXBase(on root: SCNNode) {
        if root.childNode(withName: "htBBXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberCurryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberCurryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRubberCurryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
