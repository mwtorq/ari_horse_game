import SceneKit
import UIKit

/// Soft HT PieTin accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPieTinLook3D {

    static func applyAll(on root: SCNNode) {
        addPieBody(on: root)
        addPieCrust(on: root)
        addPieFilling(on: root)
        addPieLattice(on: root)
        addPieSteam(on: root)
        addPieRack(on: root)
        addPieSlices(on: root)
        addPieFork(on: root)
        addPieCloth(on: root)
        addPieMitt(on: root)
        addPieBase(on: root)
        addPieShadow(on: root)
        polishPieTinMaterials(on: root)
    }

    private static func addPieBody(on root: SCNNode) {
        if root.childNode(withName: "htPieBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieBody"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.pieTinBody()
        b.position = SCNVector3(p.x + 0.8, 0.12, p.z + 1.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPieCrust(on root: SCNNode) {
        if root.childNode(withName: "htPieCrust", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieCrust"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.pieTinCrust()
        c.position = SCNVector3(p.x + 0.8, 0.16, p.z + 1.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPieFilling(on root: SCNNode) {
        if root.childNode(withName: "htPieFilling", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieFilling"
        let p = WorldCoords3D.place(.house)
        let f = GeometryKit3D.pieTinFilling()
        f.position = SCNVector3(p.x + 0.8, 0.17, p.z + 1.2)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addPieLattice(on root: SCNNode) {
        if root.childNode(withName: "htPieLattice", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieLattice"
        let p = WorldCoords3D.place(.house)
        let l = GeometryKit3D.pieTinLattice()
        l.position = SCNVector3(p.x + 0.8, 0.2, p.z + 1.2)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addPieSteam(on root: SCNNode) {
        if root.childNode(withName: "htPieSteam", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieSteam"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.pieTinSteam(index: i)
            s.position = SCNVector3(p.x + 0.75 + Float(i) * 0.05, 0.35 + Float(i) * 0.04, p.z + 1.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addPieRack(on root: SCNNode) {
        if root.childNode(withName: "htPieRack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieRack"
        let p = WorldCoords3D.place(.house)
        let r = GeometryKit3D.pieTinRack()
        r.position = SCNVector3(p.x + 0.8, 0.05, p.z + 1.2)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addPieSlices(on root: SCNNode) {
        if root.childNode(withName: "htPieSlices", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieSlices"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let s = GeometryKit3D.pieTinSlice(index: i)
            s.position = SCNVector3(p.x + 1.15 + Float(i) * 0.12, 0.1, p.z + 1.3)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addPieFork(on root: SCNNode) {
        if root.childNode(withName: "htPieFork", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieFork"
        let p = WorldCoords3D.place(.house)
        let f = GeometryKit3D.pieTinFork()
        f.position = SCNVector3(p.x + 1.05, 0.12, p.z + 1.35)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addPieCloth(on root: SCNNode) {
        if root.childNode(withName: "htPieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.pieTinCloth()
        c.position = SCNVector3(p.x + 0.8, 0.08, p.z + 1.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPieMitt(on root: SCNNode) {
        if root.childNode(withName: "htPieMitt", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieMitt"
        let p = WorldCoords3D.place(.house)
        let m = GeometryKit3D.pieTinMitt()
        m.position = SCNVector3(p.x + 0.5, 0.08, p.z + 1.1)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addPieBase(on root: SCNNode) {
        if root.childNode(withName: "htPieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.pieTinBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + 1.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPieShadow(on root: SCNNode) {
        if root.childNode(withName: "htPieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPieShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.pieTinShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + 1.2)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishPieTinMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
