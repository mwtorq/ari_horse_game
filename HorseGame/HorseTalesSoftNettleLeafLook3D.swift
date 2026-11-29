import SceneKit
import UIKit

/// Soft HT SoftNettleLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNettleLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addNtfBlooms(on: root)
        addNtfStems(on: root)
        addNtfLeaves(on: root)
        addNtfBees(on: root)
        addNtfDew(on: root)
        addNtfGrass(on: root)
        addNtfButterfly(on: root)
        addNtfStone(on: root)
        addNtfSoil(on: root)
        addNtfCloth(on: root)
        addNtfBase(on: root)
        addNtfShadow(on: root)
        polishSoftNettleLeafMaterials(on: root)
    }

    private static func addNtfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNtfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNettleLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtfStems(on root: SCNNode) {
        if root.childNode(withName: "htNtfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNettleLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNtfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNettleLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNtfBees(on root: SCNNode) {
        if root.childNode(withName: "htNtfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNettleLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtfDew(on root: SCNNode) {
        if root.childNode(withName: "htNtfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNettleLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNtfGrass(on root: SCNNode) {
        if root.childNode(withName: "htNtfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNettleLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNtfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNtfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNettleLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtfStone(on root: SCNNode) {
        if root.childNode(withName: "htNtfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNettleLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtfSoil(on root: SCNNode) {
        if root.childNode(withName: "htNtfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtfCloth(on root: SCNNode) {
        if root.childNode(withName: "htNtfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtfBase(on root: SCNNode) {
        if root.childNode(withName: "htNtfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtfShadow(on root: SCNNode) {
        if root.childNode(withName: "htNtfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtfShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNettleLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
