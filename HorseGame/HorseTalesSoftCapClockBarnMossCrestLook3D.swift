import SceneKit
import UIKit

/// Soft HT SoftCapClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWSBlooms(on: root)
        addJWSStems(on: root)
        addJWSLeaves(on: root)
        addJWSBees(on: root)
        addJWSDew(on: root)
        addJWSGrass(on: root)
        addJWSButterfly(on: root)
        addJWSStone(on: root)
        addJWSSoil(on: root)
        addJWSCloth(on: root)
        addJWSBase(on: root)
        addJWSShadow(on: root)
        polishSoftCapClockBarnMossCrestMaterials(on: root)
    }

    private static func addJWSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWSStems(on root: SCNNode) {
        if root.childNode(withName: "htJWSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWSBees(on root: SCNNode) {
        if root.childNode(withName: "htJWSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWSDew(on root: SCNNode) {
        if root.childNode(withName: "htJWSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWSStone(on root: SCNNode) {
        if root.childNode(withName: "htJWSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWSBase(on root: SCNNode) {
        if root.childNode(withName: "htJWSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
