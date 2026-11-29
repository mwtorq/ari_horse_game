import SceneKit
import UIKit

/// Soft HT SoftSpurBuckleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurBuckleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBIBlooms(on: root)
        addIBIStems(on: root)
        addIBILeaves(on: root)
        addIBIBees(on: root)
        addIBIDew(on: root)
        addIBIGrass(on: root)
        addIBIButterfly(on: root)
        addIBIStone(on: root)
        addIBISoil(on: root)
        addIBICloth(on: root)
        addIBIBase(on: root)
        addIBIShadow(on: root)
        polishSoftSpurBuckleBarnMossCrestMaterials(on: root)
    }

    private static func addIBIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurBuckleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBIStems(on root: SCNNode) {
        if root.childNode(withName: "htIBIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurBuckleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurBuckleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBIBees(on root: SCNNode) {
        if root.childNode(withName: "htIBIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurBuckleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBIDew(on root: SCNNode) {
        if root.childNode(withName: "htIBIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurBuckleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurBuckleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurBuckleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBIStone(on root: SCNNode) {
        if root.childNode(withName: "htIBIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurBuckleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBISoil(on root: SCNNode) {
        if root.childNode(withName: "htIBISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurBuckleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBICloth(on root: SCNNode) {
        if root.childNode(withName: "htIBICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurBuckleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBIBase(on root: SCNNode) {
        if root.childNode(withName: "htIBIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurBuckleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurBuckleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurBuckleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
