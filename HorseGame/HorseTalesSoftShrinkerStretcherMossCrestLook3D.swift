import SceneKit
import UIKit

/// Soft HT SoftShrinkerStretcherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShrinkerStretcherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVDBlooms(on: root)
        addEVDStems(on: root)
        addEVDLeaves(on: root)
        addEVDBees(on: root)
        addEVDDew(on: root)
        addEVDGrass(on: root)
        addEVDButterfly(on: root)
        addEVDStone(on: root)
        addEVDSoil(on: root)
        addEVDCloth(on: root)
        addEVDBase(on: root)
        addEVDShadow(on: root)
        polishSoftShrinkerStretcherMossCrestMaterials(on: root)
    }

    private static func addEVDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShrinkerStretcherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVDStems(on root: SCNNode) {
        if root.childNode(withName: "htEVDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShrinkerStretcherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShrinkerStretcherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVDBees(on root: SCNNode) {
        if root.childNode(withName: "htEVDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShrinkerStretcherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVDDew(on root: SCNNode) {
        if root.childNode(withName: "htEVDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShrinkerStretcherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShrinkerStretcherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShrinkerStretcherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVDStone(on root: SCNNode) {
        if root.childNode(withName: "htEVDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShrinkerStretcherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShrinkerStretcherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShrinkerStretcherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVDBase(on root: SCNNode) {
        if root.childNode(withName: "htEVDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShrinkerStretcherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShrinkerStretcherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShrinkerStretcherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
