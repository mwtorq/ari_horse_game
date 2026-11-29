import SceneKit
import UIKit

/// Soft HT SoftMortiseChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMortiseChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBYBlooms(on: root)
        addDBYStems(on: root)
        addDBYLeaves(on: root)
        addDBYBees(on: root)
        addDBYDew(on: root)
        addDBYGrass(on: root)
        addDBYButterfly(on: root)
        addDBYStone(on: root)
        addDBYSoil(on: root)
        addDBYCloth(on: root)
        addDBYBase(on: root)
        addDBYShadow(on: root)
        polishSoftMortiseChiselMossCrestMaterials(on: root)
    }

    private static func addDBYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMortiseChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBYStems(on root: SCNNode) {
        if root.childNode(withName: "htDBYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMortiseChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMortiseChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBYBees(on root: SCNNode) {
        if root.childNode(withName: "htDBYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMortiseChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBYDew(on root: SCNNode) {
        if root.childNode(withName: "htDBYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMortiseChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMortiseChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMortiseChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBYStone(on root: SCNNode) {
        if root.childNode(withName: "htDBYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMortiseChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMortiseChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMortiseChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBYBase(on root: SCNNode) {
        if root.childNode(withName: "htDBYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMortiseChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMortiseChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMortiseChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
