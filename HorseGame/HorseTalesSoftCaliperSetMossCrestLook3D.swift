import SceneKit
import UIKit

/// Soft HT SoftCaliperSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCaliperSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMIBlooms(on: root)
        addCMIStems(on: root)
        addCMILeaves(on: root)
        addCMIBees(on: root)
        addCMIDew(on: root)
        addCMIGrass(on: root)
        addCMIButterfly(on: root)
        addCMIStone(on: root)
        addCMISoil(on: root)
        addCMICloth(on: root)
        addCMIBase(on: root)
        addCMIShadow(on: root)
        polishSoftCaliperSetMossCrestMaterials(on: root)
    }

    private static func addCMIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCaliperSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMIStems(on root: SCNNode) {
        if root.childNode(withName: "htCMIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCaliperSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCaliperSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMIBees(on root: SCNNode) {
        if root.childNode(withName: "htCMIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCaliperSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMIDew(on root: SCNNode) {
        if root.childNode(withName: "htCMIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCaliperSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCaliperSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCaliperSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMIStone(on root: SCNNode) {
        if root.childNode(withName: "htCMIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCaliperSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMISoil(on root: SCNNode) {
        if root.childNode(withName: "htCMISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCaliperSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMICloth(on root: SCNNode) {
        if root.childNode(withName: "htCMICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCaliperSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMIBase(on root: SCNNode) {
        if root.childNode(withName: "htCMIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCaliperSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCaliperSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCaliperSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
