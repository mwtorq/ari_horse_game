import SceneKit
import UIKit

/// Soft HT SoftChapsBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGTBlooms(on: root)
        addIGTStems(on: root)
        addIGTLeaves(on: root)
        addIGTBees(on: root)
        addIGTDew(on: root)
        addIGTGrass(on: root)
        addIGTButterfly(on: root)
        addIGTStone(on: root)
        addIGTSoil(on: root)
        addIGTCloth(on: root)
        addIGTBase(on: root)
        addIGTShadow(on: root)
        polishSoftChapsBrushMossCrestMaterials(on: root)
    }

    private static func addIGTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGTStems(on root: SCNNode) {
        if root.childNode(withName: "htIGTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGTBees(on root: SCNNode) {
        if root.childNode(withName: "htIGTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGTDew(on root: SCNNode) {
        if root.childNode(withName: "htIGTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGTStone(on root: SCNNode) {
        if root.childNode(withName: "htIGTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGTBase(on root: SCNNode) {
        if root.childNode(withName: "htIGTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
