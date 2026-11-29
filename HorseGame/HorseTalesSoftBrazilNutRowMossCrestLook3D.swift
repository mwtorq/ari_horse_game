import SceneKit
import UIKit

/// Soft HT SoftBrazilNutRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrazilNutRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALOBlooms(on: root)
        addALOStems(on: root)
        addALOLeaves(on: root)
        addALOBees(on: root)
        addALODew(on: root)
        addALOGrass(on: root)
        addALOButterfly(on: root)
        addALOStone(on: root)
        addALOSoil(on: root)
        addALOCloth(on: root)
        addALOBase(on: root)
        addALOShadow(on: root)
        polishSoftBrazilNutRowMossCrestMaterials(on: root)
    }

    private static func addALOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrazilNutRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALOStems(on root: SCNNode) {
        if root.childNode(withName: "htALOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrazilNutRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrazilNutRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALOBees(on root: SCNNode) {
        if root.childNode(withName: "htALOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrazilNutRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALODew(on root: SCNNode) {
        if root.childNode(withName: "htALODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrazilNutRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALOGrass(on root: SCNNode) {
        if root.childNode(withName: "htALOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrazilNutRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrazilNutRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALOStone(on root: SCNNode) {
        if root.childNode(withName: "htALOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrazilNutRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALOSoil(on root: SCNNode) {
        if root.childNode(withName: "htALOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBrazilNutRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALOCloth(on root: SCNNode) {
        if root.childNode(withName: "htALOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBrazilNutRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALOBase(on root: SCNNode) {
        if root.childNode(withName: "htALOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBrazilNutRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALOShadow(on root: SCNNode) {
        if root.childNode(withName: "htALOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBrazilNutRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrazilNutRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
