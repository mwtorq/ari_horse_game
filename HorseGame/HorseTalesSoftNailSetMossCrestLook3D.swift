import SceneKit
import UIKit

/// Soft HT SoftNailSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNailSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDCBlooms(on: root)
        addCDCStems(on: root)
        addCDCLeaves(on: root)
        addCDCBees(on: root)
        addCDCDew(on: root)
        addCDCGrass(on: root)
        addCDCButterfly(on: root)
        addCDCStone(on: root)
        addCDCSoil(on: root)
        addCDCCloth(on: root)
        addCDCBase(on: root)
        addCDCShadow(on: root)
        polishSoftNailSetMossCrestMaterials(on: root)
    }

    private static func addCDCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNailSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDCStems(on root: SCNNode) {
        if root.childNode(withName: "htCDCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNailSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNailSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDCBees(on root: SCNNode) {
        if root.childNode(withName: "htCDCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNailSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDCDew(on root: SCNNode) {
        if root.childNode(withName: "htCDCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNailSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNailSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNailSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDCStone(on root: SCNNode) {
        if root.childNode(withName: "htCDCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNailSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDCBase(on root: SCNNode) {
        if root.childNode(withName: "htCDCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNailSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
