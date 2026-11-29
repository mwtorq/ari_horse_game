import SceneKit
import UIKit

/// Soft HT SoftRatchetBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRatchetBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPDBlooms(on: root)
        addCPDStems(on: root)
        addCPDLeaves(on: root)
        addCPDBees(on: root)
        addCPDDew(on: root)
        addCPDGrass(on: root)
        addCPDButterfly(on: root)
        addCPDStone(on: root)
        addCPDSoil(on: root)
        addCPDCloth(on: root)
        addCPDBase(on: root)
        addCPDShadow(on: root)
        polishSoftRatchetBuckleMossCrestMaterials(on: root)
    }

    private static func addCPDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRatchetBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPDStems(on root: SCNNode) {
        if root.childNode(withName: "htCPDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRatchetBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRatchetBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPDBees(on root: SCNNode) {
        if root.childNode(withName: "htCPDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRatchetBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPDDew(on root: SCNNode) {
        if root.childNode(withName: "htCPDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRatchetBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRatchetBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRatchetBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPDStone(on root: SCNNode) {
        if root.childNode(withName: "htCPDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRatchetBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRatchetBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRatchetBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPDBase(on root: SCNNode) {
        if root.childNode(withName: "htCPDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRatchetBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRatchetBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRatchetBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
