import SceneKit
import UIKit

/// Soft HT SoftStirrupClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXEBlooms(on: root)
        addHXEStems(on: root)
        addHXELeaves(on: root)
        addHXEBees(on: root)
        addHXEDew(on: root)
        addHXEGrass(on: root)
        addHXEButterfly(on: root)
        addHXEStone(on: root)
        addHXESoil(on: root)
        addHXECloth(on: root)
        addHXEBase(on: root)
        addHXEShadow(on: root)
        polishSoftStirrupClockMossCrestMaterials(on: root)
    }

    private static func addHXEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXEStems(on root: SCNNode) {
        if root.childNode(withName: "htHXEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXEBees(on root: SCNNode) {
        if root.childNode(withName: "htHXEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXEDew(on root: SCNNode) {
        if root.childNode(withName: "htHXEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXEStone(on root: SCNNode) {
        if root.childNode(withName: "htHXEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXESoil(on root: SCNNode) {
        if root.childNode(withName: "htHXESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXECloth(on root: SCNNode) {
        if root.childNode(withName: "htHXECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXEBase(on root: SCNNode) {
        if root.childNode(withName: "htHXEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
