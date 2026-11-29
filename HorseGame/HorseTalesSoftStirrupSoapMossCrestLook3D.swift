import SceneKit
import UIKit

/// Soft HT SoftStirrupSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWTBlooms(on: root)
        addHWTStems(on: root)
        addHWTLeaves(on: root)
        addHWTBees(on: root)
        addHWTDew(on: root)
        addHWTGrass(on: root)
        addHWTButterfly(on: root)
        addHWTStone(on: root)
        addHWTSoil(on: root)
        addHWTCloth(on: root)
        addHWTBase(on: root)
        addHWTShadow(on: root)
        polishSoftStirrupSoapMossCrestMaterials(on: root)
    }

    private static func addHWTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWTStems(on root: SCNNode) {
        if root.childNode(withName: "htHWTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWTBees(on root: SCNNode) {
        if root.childNode(withName: "htHWTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWTDew(on root: SCNNode) {
        if root.childNode(withName: "htHWTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWTStone(on root: SCNNode) {
        if root.childNode(withName: "htHWTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWTBase(on root: SCNNode) {
        if root.childNode(withName: "htHWTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
