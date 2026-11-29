import SceneKit
import UIKit

/// Soft HT SoftCounterCanterMarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCounterCanterMarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPDBlooms(on: root)
        addFPDStems(on: root)
        addFPDLeaves(on: root)
        addFPDBees(on: root)
        addFPDDew(on: root)
        addFPDGrass(on: root)
        addFPDButterfly(on: root)
        addFPDStone(on: root)
        addFPDSoil(on: root)
        addFPDCloth(on: root)
        addFPDBase(on: root)
        addFPDShadow(on: root)
        polishSoftCounterCanterMarkMossCrestMaterials(on: root)
    }

    private static func addFPDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCounterCanterMarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPDStems(on root: SCNNode) {
        if root.childNode(withName: "htFPDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCounterCanterMarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCounterCanterMarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPDBees(on root: SCNNode) {
        if root.childNode(withName: "htFPDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCounterCanterMarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPDDew(on root: SCNNode) {
        if root.childNode(withName: "htFPDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCounterCanterMarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCounterCanterMarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCounterCanterMarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPDStone(on root: SCNNode) {
        if root.childNode(withName: "htFPDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCounterCanterMarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCounterCanterMarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCounterCanterMarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPDBase(on root: SCNNode) {
        if root.childNode(withName: "htFPDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCounterCanterMarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCounterCanterMarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCounterCanterMarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
