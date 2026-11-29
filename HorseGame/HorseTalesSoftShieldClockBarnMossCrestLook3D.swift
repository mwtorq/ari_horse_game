import SceneKit
import UIKit

/// Soft HT SoftShieldClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPIBlooms(on: root)
        addJPIStems(on: root)
        addJPILeaves(on: root)
        addJPIBees(on: root)
        addJPIDew(on: root)
        addJPIGrass(on: root)
        addJPIButterfly(on: root)
        addJPIStone(on: root)
        addJPISoil(on: root)
        addJPICloth(on: root)
        addJPIBase(on: root)
        addJPIShadow(on: root)
        polishSoftShieldClockBarnMossCrestMaterials(on: root)
    }

    private static func addJPIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPIStems(on root: SCNNode) {
        if root.childNode(withName: "htJPIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPIBees(on root: SCNNode) {
        if root.childNode(withName: "htJPIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPIDew(on root: SCNNode) {
        if root.childNode(withName: "htJPIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPIStone(on root: SCNNode) {
        if root.childNode(withName: "htJPIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPISoil(on root: SCNNode) {
        if root.childNode(withName: "htJPISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPICloth(on root: SCNNode) {
        if root.childNode(withName: "htJPICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPIBase(on root: SCNNode) {
        if root.childNode(withName: "htJPIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShieldClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
