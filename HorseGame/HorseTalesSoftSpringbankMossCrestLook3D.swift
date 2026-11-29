import SceneKit
import UIKit

/// Soft HT SoftSpringbankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringbankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOpiBlooms(on: root)
        addOpiStems(on: root)
        addOpiLeaves(on: root)
        addOpiBees(on: root)
        addOpiDew(on: root)
        addOpiGrass(on: root)
        addOpiButterfly(on: root)
        addOpiStone(on: root)
        addOpiSoil(on: root)
        addOpiCloth(on: root)
        addOpiBase(on: root)
        addOpiShadow(on: root)
        polishSoftSpringbankMossCrestMaterials(on: root)
    }

    private static func addOpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringbankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpiStems(on root: SCNNode) {
        if root.childNode(withName: "htOpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringbankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringbankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOpiBees(on root: SCNNode) {
        if root.childNode(withName: "htOpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringbankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpiDew(on root: SCNNode) {
        if root.childNode(withName: "htOpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringbankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htOpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringbankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringbankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpiStone(on root: SCNNode) {
        if root.childNode(withName: "htOpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringbankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htOpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpringbankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htOpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpringbankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpiBase(on root: SCNNode) {
        if root.childNode(withName: "htOpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpringbankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htOpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpringbankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringbankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
