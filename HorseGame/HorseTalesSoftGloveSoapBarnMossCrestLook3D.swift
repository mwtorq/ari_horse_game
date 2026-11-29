import SceneKit
import UIKit

/// Soft HT SoftGloveSoapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveSoapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEDBlooms(on: root)
        addIEDStems(on: root)
        addIEDLeaves(on: root)
        addIEDBees(on: root)
        addIEDDew(on: root)
        addIEDGrass(on: root)
        addIEDButterfly(on: root)
        addIEDStone(on: root)
        addIEDSoil(on: root)
        addIEDCloth(on: root)
        addIEDBase(on: root)
        addIEDShadow(on: root)
        polishSoftGloveSoapBarnMossCrestMaterials(on: root)
    }

    private static func addIEDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveSoapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEDStems(on root: SCNNode) {
        if root.childNode(withName: "htIEDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveSoapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveSoapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEDBees(on root: SCNNode) {
        if root.childNode(withName: "htIEDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveSoapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEDDew(on root: SCNNode) {
        if root.childNode(withName: "htIEDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveSoapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveSoapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveSoapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEDStone(on root: SCNNode) {
        if root.childNode(withName: "htIEDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveSoapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveSoapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveSoapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEDBase(on root: SCNNode) {
        if root.childNode(withName: "htIEDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveSoapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveSoapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveSoapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
