import SceneKit
import UIKit

/// Soft HT SoftBootShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFPBlooms(on: root)
        addIFPStems(on: root)
        addIFPLeaves(on: root)
        addIFPBees(on: root)
        addIFPDew(on: root)
        addIFPGrass(on: root)
        addIFPButterfly(on: root)
        addIFPStone(on: root)
        addIFPSoil(on: root)
        addIFPCloth(on: root)
        addIFPBase(on: root)
        addIFPShadow(on: root)
        polishSoftBootShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIFPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFPStems(on root: SCNNode) {
        if root.childNode(withName: "htIFPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFPBees(on root: SCNNode) {
        if root.childNode(withName: "htIFPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFPDew(on root: SCNNode) {
        if root.childNode(withName: "htIFPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFPStone(on root: SCNNode) {
        if root.childNode(withName: "htIFPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFPBase(on root: SCNNode) {
        if root.childNode(withName: "htIFPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
