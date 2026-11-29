import SceneKit
import UIKit

/// Soft HT SoftMustadLiBeroMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustadLiBeroMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHABlooms(on: root)
        addCHAStems(on: root)
        addCHALeaves(on: root)
        addCHABees(on: root)
        addCHADew(on: root)
        addCHAGrass(on: root)
        addCHAButterfly(on: root)
        addCHAStone(on: root)
        addCHASoil(on: root)
        addCHACloth(on: root)
        addCHABase(on: root)
        addCHAShadow(on: root)
        polishSoftMustadLiBeroMossCrestMaterials(on: root)
    }

    private static func addCHABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustadLiBeroMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHAStems(on root: SCNNode) {
        if root.childNode(withName: "htCHAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustadLiBeroMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustadLiBeroMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHABees(on root: SCNNode) {
        if root.childNode(withName: "htCHABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustadLiBeroMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHADew(on root: SCNNode) {
        if root.childNode(withName: "htCHADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustadLiBeroMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustadLiBeroMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustadLiBeroMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHAStone(on root: SCNNode) {
        if root.childNode(withName: "htCHAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustadLiBeroMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHASoil(on root: SCNNode) {
        if root.childNode(withName: "htCHASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustadLiBeroMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHACloth(on root: SCNNode) {
        if root.childNode(withName: "htCHACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustadLiBeroMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHABase(on root: SCNNode) {
        if root.childNode(withName: "htCHABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustadLiBeroMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustadLiBeroMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustadLiBeroMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
