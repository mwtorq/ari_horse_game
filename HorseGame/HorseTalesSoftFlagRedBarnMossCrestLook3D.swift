import SceneKit
import UIKit

/// Soft HT SoftFlagRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWFBlooms(on: root)
        addIWFStems(on: root)
        addIWFLeaves(on: root)
        addIWFBees(on: root)
        addIWFDew(on: root)
        addIWFGrass(on: root)
        addIWFButterfly(on: root)
        addIWFStone(on: root)
        addIWFSoil(on: root)
        addIWFCloth(on: root)
        addIWFBase(on: root)
        addIWFShadow(on: root)
        polishSoftFlagRedBarnMossCrestMaterials(on: root)
    }

    private static func addIWFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWFStems(on root: SCNNode) {
        if root.childNode(withName: "htIWFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWFBees(on root: SCNNode) {
        if root.childNode(withName: "htIWFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWFDew(on root: SCNNode) {
        if root.childNode(withName: "htIWFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWFStone(on root: SCNNode) {
        if root.childNode(withName: "htIWFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWFBase(on root: SCNNode) {
        if root.childNode(withName: "htIWFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
