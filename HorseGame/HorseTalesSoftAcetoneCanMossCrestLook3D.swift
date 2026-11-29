import SceneKit
import UIKit

/// Soft HT SoftAcetoneCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAcetoneCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDISBlooms(on: root)
        addDISStems(on: root)
        addDISLeaves(on: root)
        addDISBees(on: root)
        addDISDew(on: root)
        addDISGrass(on: root)
        addDISButterfly(on: root)
        addDISStone(on: root)
        addDISSoil(on: root)
        addDISCloth(on: root)
        addDISBase(on: root)
        addDISShadow(on: root)
        polishSoftAcetoneCanMossCrestMaterials(on: root)
    }

    private static func addDISBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDISBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAcetoneCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDISStems(on root: SCNNode) {
        if root.childNode(withName: "htDISStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAcetoneCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDISLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDISLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAcetoneCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDISBees(on root: SCNNode) {
        if root.childNode(withName: "htDISBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAcetoneCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDISDew(on root: SCNNode) {
        if root.childNode(withName: "htDISDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAcetoneCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDISGrass(on root: SCNNode) {
        if root.childNode(withName: "htDISGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAcetoneCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDISButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDISButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAcetoneCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDISStone(on root: SCNNode) {
        if root.childNode(withName: "htDISStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAcetoneCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDISSoil(on root: SCNNode) {
        if root.childNode(withName: "htDISSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAcetoneCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDISCloth(on root: SCNNode) {
        if root.childNode(withName: "htDISCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAcetoneCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDISBase(on root: SCNNode) {
        if root.childNode(withName: "htDISBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAcetoneCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDISShadow(on root: SCNNode) {
        if root.childNode(withName: "htDISShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDISShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAcetoneCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAcetoneCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
